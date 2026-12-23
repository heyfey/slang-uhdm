module leaf(input logic [1:0] a, output logic y);
  assign y = ^a;
endmodule
module mid(output logic [1:0] y);
  for (genvar i = 0; i < 2; i++) begin : g
    leaf l(.a(i[1:0]), .y(y[i]));
  end
endmodule
module top(output logic [1:0] y, output logic [1:0] z, output logic [5:0] w);
  mid m0(.y(y));
  mid m1(.y(z));
  for (genvar k = 0; k < 3; k++) begin : h
    mid m(.y(w[2*k +: 2]));
  end
endmodule
