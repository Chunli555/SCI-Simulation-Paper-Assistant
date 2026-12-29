function R=check_pairs(file,out)
T=readtable(file,'TextType','string');
K={'case_id','quantity','unit','role'};
assert(height(T)>0);
for k=K
 v=T.(k{1}); assert(~any(ismissing(v)));
 v=strip(string(v)); assert(all(strlength(v)>0)); T.(k{1})=v;
end
assert(all(ismember(T.role,["backcalc","calibration","holdout","experiment"])));
A=T{:,{'sample','reference','prediction'}};
assert(isnumeric(A)&&all(isfinite(A),'all'));
assert(height(unique(T(:,[K {'sample'}]),'rows'))==height(T),'Duplicate samples');
[G,R]=findgroups(T(:,K));
e=T.prediction-T.reference;
R.N=splitapply(@numel,e,G);
R.Bias=splitapply(@mean,e,G);
R.MAE=splitapply(@(v)mean(abs(v)),e,G);
R.RMSE=splitapply(@(v)sqrt(mean(v.^2)),e,G);
R.MaxAbs=splitapply(@(v)max(abs(v)),e,G);
s=splitapply(@(v)max(v)-min(v),T.reference,G);
s(s==0)=NaN; R.NRMSE_range=R.RMSE./s;
writetable(R,out);
end
