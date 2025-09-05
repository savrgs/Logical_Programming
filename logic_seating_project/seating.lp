% Please provide the names of your (up to three) group members:
% -
% -
% -

%* DATA *%

% Please feel free to use, modify or drop the below auxiliary predicates...

glimpse(-1,0;0,-1;0,1).

seat(1..R,1..C) :- rows(R), cols(C).

view(X1,Y1,X2,Y2) :- seat(X1,Y1), seat(X2,Y2), glimpse(DX,DY),
                     X2 = X1+DX, Y2 = Y1+DY.

%* IMPLEMENTATION *%

% This is your task...



%* DISPLAY *%

#show at/3.

%*
Instances and their solutions can also be visualized at the ASP Chef website:

https://asp-chef.alviano.net/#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%21
*%
