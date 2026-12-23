// task in child generate for two twice
module child(input logic [3:0] a, output logic [3:0] y);
  task automatic t(input logic [3:0] v, output logic [3:0] r);
    r = v ^ 4'h5;
  endtask
  always_comb t(a, y);
endmodule
module mid(input logic [3:0] a, output logic [3:0] y [2]);
  for (genvar g = 0; g < 2; g++) begin : gf
    child u(.a(a), .y(y[g]));
  end
endmodule
module top(input logic [3:0] a, output logic [3:0] y [2], output logic [3:0] z [2]);
  mid m0(.a(a), .y(y));
  mid m1(.a(~a), .y(z));
endmodule
