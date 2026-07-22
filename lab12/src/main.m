clear, clf, hold off
c=150; axis([0 c 0 c])

acel=zeros(1,c); bcel=zeros(1,c);
for i=1:c
  acel(i)=round(rand);
end
hold on;

j=c; mcel = zeros(c,c);

while j>0
  mcel(c-j+1,:)=acel;
  for i=1:c
    l=i-1; r=i+1;
    if l<1
      l=c;
    end
    if r>c
      r=1;
    end

    suma = acel(l) + acel(i) + acel(r);
    switch suma
      case 0
        bcel(i)=1;
      case 1
        bcel(i)=1;
        if acel(l)==1
          bcel(i)=0;
        end
      case 2
        bcel(i)=0;
      case 3
        bcel(i)=1;
    end
  end
  for k=1:c
    if bcel(k)==1
      plot(k,j,'.k');
    end
  end
  acel=bcel;
  j=j-1;
end
mcel;
saveas(gcf, 'main.png');
% Imagen = mat2gray(mcel);
% imshow(Imagen);
