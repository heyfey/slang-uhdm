module sink #(parameter type DT = bit) (input DT din, output logic par);
  assign par = ^din;
endmodule
module src #(parameter int unsigned WD = 3, parameter type DATA = logic [WD:0]) (input DATA x, output logic [2:0] p);
  sink #(.DT(DATA)) s0 (.din(x), .par(p[0]));
  sink #(.DT(DATA)) s1 (.din(x), .par(p[1]));
  sink #(.DT(DATA)) s2 (.din(x), .par(p[2]));
endmodule
