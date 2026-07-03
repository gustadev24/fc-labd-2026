clear; clf; hold off;
xa=-0.6:0.1:0.6;
ya=-0.6:0.1:0.6;
B1=+1;B2=+1
x1=+1; x2=-1; x3=+1; x4=-1;
y1=+1; y2=-1; y3=-1; y4=+1;
[x,y]=meshgrid(xa,ya);
Bx=-B1*(y-y1)./((x-x1).^2+(y-y1).^2)-B2*(y-y2)./((x-x2).^2;
By=+B1*(x-x1)./((x-x1).^2+(y-y1).^2)+B2*(x-x2)./((x-x2).^2;
quiver(x,y,Bx,By,2.0);
axis square
