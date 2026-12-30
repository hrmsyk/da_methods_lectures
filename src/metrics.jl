# 評価指標

"""
    rmse(xa, xt)

各時刻の二乗平均平方根誤差。`xa`, `xt` は nx×nt 行列（ベクトルなら 1 時刻分）。
"""
rmse(xa::AbstractVector, xt::AbstractVector) = sqrt(mean(abs2, xa .- xt))
rmse(xa::AbstractMatrix, xt::AbstractMatrix) = vec(sqrt.(mean(abs2, xa .- xt; dims=1)))

"""
    mean_rmse(xa, xt; skip=0, steps=nothing)

先頭 `skip` 時刻（スピンアップ）を除いた RMSE の時間平均。
`steps` にステップ番号（0 始まり。`exp.obs_steps` や `info[:analysis_steps]` と同じ数え方）を渡すと、
そのうち `skip` 以降の時刻だけで平均する（解析時刻だけの誤差を見るとき）。
"""
function mean_rmse(xa::AbstractMatrix, xt::AbstractMatrix; skip::Integer=0, steps=nothing)
    cols = steps === nothing ? (skip+1:size(xa, 2)) : [s + 1 for s in steps if s >= skip]
    return mean(rmse(xa[:, cols], xt[:, cols]))
end

"""
    ensemble_spread(E)

アンサンブル `E`（nx×m）のスプレッド：成分ごとの不偏分散の平均の平方根。
"""
ensemble_spread(E::AbstractMatrix) = sqrt(mean(var(E; dims=2)))

"""
    mean_rmse(res::DAResult, exp::TwinExperiment; skip=0, steps=nothing, filter=false)

`filter=true` にすると、`res.xa` の代わりに「各時刻までの観測だけを使った推定」`res.info[:filter]` の誤差を返す
（4D-Var、弱拘束 4D-Var、4DEnVar、EnKS、IEnKS。フィルタ型の手法では `res.xa` がそれに当たるので、同じ値になる）。
"""
mean_rmse(res::DAResult, exp::TwinExperiment; skip::Integer=0, steps=nothing, filter::Bool=false) =
    mean_rmse(filter ? filter_estimate(res) : res.xa, exp.xt; skip, steps)

"""
    filter_estimate(res::DAResult)

各時刻までの観測だけを使った推定（nx×(nsteps+1)）。窓やラグの中の後の観測も使う手法（4D-Var、弱拘束 4D-Var、4DEnVar、
EnKS、IEnKS）では `res.info[:filter]`、それ以外の手法では `res.xa` そのもの。
"""
filter_estimate(res::DAResult) = get(res.info, :filter, res.xa)

"""
    filter_result(res::DAResult)

`xa` とスプレッドを「各時刻までの観測だけを使った推定」に置き換えた `DAResult`。フィルタ型の手法ではもとのまま。
`summary_table` や作図関数で、4D-Var などをフィルタと同じ条件で比べるときに使う：
`plot_summary(exp, filter_result.(results))`。
"""
function filter_result(res::DAResult)
    haskey(res.info, :filter) || return res
    return DAResult(res.method, res.info[:filter], get(res.info, :filter_spread, Float64[]), res.elapsed, res.info)
end

"""
    analysis_steps(res::DAResult, exp::TwinExperiment)

解析を行ったステップ番号。窓ごとに解析する手法（4D-Var、弱拘束 4D-Var、4DEnVar）では窓の終わり、それ以外では観測時刻。
"""
analysis_steps(res::DAResult, exp::TwinExperiment) = get(res.info, :analysis_steps, exp.obs_steps)
