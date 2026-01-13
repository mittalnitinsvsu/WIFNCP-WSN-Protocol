
function [o] = DrawConvergenceCurves(p,Max_iteration)
figure(15);
hold off;
plot(p(1:1:Max_iteration),'DisplayName','WIFN','Marker','+', 'Color', 'b');

title(['\fontsize{12}\bf Convergence curves']);
 xlabel('\fontsize{12}\bf Iteration');ylabel('\fontsize{12}\bf Average Best-so-far');
 legend('\fontsize{10}\bf WIFN')
 grid on
 axis tight
 hold on
 
end