localparam D = 6;
localparam int E = 3;
package pk;
  localparam F = 5;
endpackage
module child #(parameter P = 32, parameter int Q = 1, parameter R = 8'd7) (output logic [7:0] o);
  assign o = 8'd0;
endmodule
module dut (output logic [7:0] o [5], input clk);
  child #(.P($unsigned(-3))) u0 (.o(o[0]));
  child #(.P(unsigned'(-5)), .R($unsigned(-2))) u1 (.o(o[1]));
  child #(.P($unsigned(7)), .Q($unsigned(-1))) u2 (.o(o[2]));
  child #(.P($signed(-3))) u3 (.o(o[3]));
  child #(.P($unsigned(-8'sd3))) u4 (.o(o[4]));
  logic [3:0] m [D];
  if (1) begin : g
    logic [3:0] r [D];
    logic [E-1:0] s [D];
    for (genvar i = 0; i < 2; i++) begin : h
      logic [D-1:0] t [pk::F];
      logic u [E];
    end
  end
endmodule
