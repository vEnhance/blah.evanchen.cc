size(7cm);
usepackage("amsmath");
defaultpen(fontsize(11pt));
pair origin = (0,0);

pair v1 = (3.6,0.7);
pair v2 = (-2,1.1);
pair v3 = (0.5,3.3);

fill(origin--v1--(v1+v3)--v3--cycle, rgb(0.9,0.9,1));
fill(origin--v2--(v2+v3)--v3--cycle, rgb(0.95,0.95,1));
fill(shift(v3)*(origin--v1--(v1+v2)--v2--cycle), rgb(0.9,0.95,1));

// Back edges (dashed)
draw(v1--(v1+v2), grey+dashed, Margins);
draw(v2--(v1+v2), grey+dashed, Margins);
draw((v1+v2)--(v1+v2+v3), grey+dashed, Margins);
dot(v1+v2, grey);

draw(v1--(v1+v3), Margins);
draw(v2--(v2+v3), Margins);
draw(v3--(v1+v3), Margins);
draw(v3--(v2+v3), Margins);
draw((v1+v3)--(v1+v2+v3), Margins);
draw((v2+v3)--(v1+v2+v3), Margins);

draw(origin--v1, red + 1.5, EndArrow(8), Margins);
draw(origin--v2, red + 1.5, EndArrow(8), Margins);
draw(origin--v3, red + 1.5, EndArrow(8), Margins);

dot("$\mathbf{0}$", origin, dir(270));
dot("$\mathbf{v}_1$", v1, dir(-45), red);
dot("$\mathbf{v}_2$", v2, dir(225), red);
dot("$\mathbf{v}_3$", v3, dir(-35), red);
dot(v1+v3);
dot(v2+v3);
dot("$\mathbf{v}_1+\mathbf{v}_2+\mathbf{v}_3$", v1+v2+v3, dir(90));
