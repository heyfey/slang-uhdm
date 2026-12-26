// instances: an array of instances with a sliced and a concatenated
// connection, a connection that is an expression, an unconnected and an
// empty connection, an unpacked array variable and an instance inside a
// generate loop
module cell_m(input logic [1:0] a, input logic e, output logic q);
  assign q = e & ^a;
endmodule
module top(input logic [7:0] d, input logic en, output logic [3:0] q, output logic [1:0] z);
  cell_m row [3:0] (.a(d), .e(en), .q(q));
  cell_m one (.a({d[7], d[0]}), .e(en | d[1]), .q(z[0]));
  cell_m two (.a(d[3:2]), .e(), .q());
  for (genvar g = 0; g < 2; g++) begin : gl
    logic [1:0] mem [0:1];
    logic w;
    cell_m gi (.a(mem[g]), .e(en), .q(w));
    assign mem[0] = d[1:0];
    assign mem[1] = d[3:2];
  end
  assign z[1] = gl[1].w;
endmodule
