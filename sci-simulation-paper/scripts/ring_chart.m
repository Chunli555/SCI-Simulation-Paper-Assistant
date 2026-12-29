function ring_chart(base,heading,sub,centre,sectors,inner,outer)
assert(numel(sectors)==3 && numel(inner)==8 && numel(outer)==8);
ink=[35 57 56]/255; red=[236 107 92]/255; green=[119 173 66]/255;
f=figure('Visible','off','Color','w','Position',[30 30 950 1050]);
cleanup=onCleanup(@()close(f));
axes(f,'Position',[0 0 1 1]); hold on; axis equal off; xlim([-1.23 1.23]); ylim([-1.32 1.40]);
label(0,1.31,heading,17,0,'bold'); label(0,1.22,sub,11,0,'normal');
rot=[0 60 -60];
for j=1:3
 a=90-120*(j-1); t=linspace(a-57,a+57,200);
 patch([1.15*cosd(t) 1.04*cosd(flip(t))],[1.15*sind(t) 1.04*sind(flip(t))],[.91 .95 .86],'EdgeColor',ink,'LineWidth',1.5);
 label(1.095*cosd(a),1.095*sind(a),sectors(j),11,rot(j),'bold');
 arrow(1.095*cosd(a-57),1.095*sind(a-57),1.095*cosd(a-63),1.095*sind(a-63));
end
t=linspace(0,2*pi,361);
plot(.49*cos(t),.49*sin(t),'Color',[.97 .83 .81],'LineWidth',12);
plot(.86*cos(t),.86*sin(t),'Color',[.84 .91 .76],'LineWidth',12);
for j=1:8
 a=90-45*(j-1); x=cosd(a); y=sind(a);
 arrow(.62*x,.62*y,.703*x,.703*y);
 node(.49*x,.49*y,.13,red,1.4,inner(j));
 node(.86*x,.86*y,.157,green,3,outer(j));
end
p=[-.22 -.15 -.115 .115 .15 .22]; q=[.065 .065 .025 .025 .065 .065];
patch([p flip(p)],[q -flip(q)]+.075,[.84 .91 .76],'EdgeColor',ink,'LineWidth',2);
arrow(.23,.075,.31,.075); arrow(-.23,.075,-.31,.075);
label(0,-.09,centre,12,0,'bold');
node(-.94,-1.235,.022,red,1.4,""); node(-.14,-1.235,.022,green,2,"");
arrow(.58,-1.235,.68,-1.235);
label(-.6,-1.235,"Starting assumption",10,0,'normal');
label(.13,-1.235,"Numerical test",10,0,'normal');
label(.92,-1.235,"Comparison",10,0,'normal');
exportgraphics(f,[char(base) '.pdf'],'ContentType','vector');
exportgraphics(f,[char(base) '.png'],'Resolution',300);
 function node(x0,y0,r,c,w,s)
  patch(x0+r*cos(t),y0+r*sin(t),'w','EdgeColor',c,'LineWidth',w);
  label(x0,y0,s,9,0,'normal');
 end
 function label(x0,y0,s,sz,r,wt)
  text(x0,y0,strrep(char(s),'|',newline),'FontName','Arial','FontSize',sz,'FontWeight',wt,'Rotation',r,'Color',ink,'HorizontalAlignment','center','Interpreter','none');
 end
 function arrow(x1,y1,x2,y2)
  u=[x2-x1 y2-y1]; u=u/norm(u); b=[x2 y2]-.035*u; d=.019*[-u(2) u(1)];
  plot([x1 b(1)],[y1 b(2)],'Color',ink,'LineWidth',2.4);
  patch([x2 b(1)+d(1) b(1)-d(1)],[y2 b(2)+d(2) b(2)-d(2)],ink,'EdgeColor','none');
 end
end
