function [root, iter, xHistory] = newtonRaphson(~, f, df, x0, tol, maxIter)
            iter = 0;
            x = x0;
            xHistory = x;
            while iter < maxIter
                f_val = f(x);
                df_val = df(x);
                if abs(df_val) < eps
                    root = NaN;
                    return;
                end
                x_new = x - f_val / df_val;
                xHistory(end+1) = x_new;
                if norm(x_new - x) < tol
                    root = x_new;
                    iter = iter + 1;
                    return;
                end
                x = x_new;
                iter = iter + 1;
            end
            root = NaN;
        end