function selftest()
d=tempname; mkdir(d); disp(d);
a=fullfile(d,'input.csv'); b=fullfile(d,'result.csv');
writelines(["case_id,quantity,unit,role,sample,reference,prediction";"A,F,N,backcalc,1,0,1";"A,F,N,backcalc,2,2,1";"B,F,N,holdout,1,3,3"],a);
R=check_pairs(a,b);
assert(height(R)==2 && R.RMSE(1)==1 && R.Bias(1)==0 && R.NRMSE_range(1)==0.5 && isnan(R.NRMSE_range(2)));
writelines("B,F,N,holdout,1,3,3",a,'WriteMode','append');
try
 check_pairs(a,b); error('Duplicate passed');
catch ex
 assert(contains(ex.message,'Duplicate samples'));
end
ring_chart(fullfile(d,'demo'),"LAYOUT TEST","Synthetic example","DEMO",["NETWORK","CELL","SPECIMEN"],"Assumption|"+(1:8),"Test|"+(1:8));
assert(isfile(fullfile(d,'demo.pdf')) && isfile(fullfile(d,'demo.png')));
disp('PASS');
end
