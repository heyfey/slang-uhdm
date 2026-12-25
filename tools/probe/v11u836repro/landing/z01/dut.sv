// non-ANSI ports whose declarations carry attributes: several groups, a
// value that is a string, a number and an expression, a list of names in
// one declaration, a port declared again as a variable or a net, ranges;
// attributes before a process, an instance and a generate loop's instance
module sub(a, b, y);
  (* keep *) input a;
  (* mark = "x" *) (* weight = 3 *) input [1:0] b;
  (* drive = 1 + 2, late *) output y;
  reg y;
  always @* y = a & b[0];
endmodule
(* top_attr = 2, blackbox_like *)
module top(clk, d, q, bus, z);
  (* clock *) input clk;
  (* data *) (* width = 4 *) input [3:0] d;
  (* state = "reg" *) output [3:0] q;
  (* shared *) inout bus;
  output z;
  (* declared_again *) wire z;
  reg [3:0] q;
  wire w0, w1;
  (* seq = 1 *) always @(posedge clk) q <= d;
  (* init_blk *) initial q = 4'd0;
  (* inst_a *) (* inst_b = 5 *) sub u0(.a(d[0]), .b(d[2:1]), .y(w0));
  genvar i;
  generate
    for (i = 0; i < 1; i = i + 1) begin : g
      (* in_gen *) sub u(.a(d[3]), .b(d[1:0]), .y(w1));
    end
  endgenerate
  assign z = w0 ^ w1;
  assign bus = z ? 1'bz : 1'b0;
endmodule
