// landing 885 z03: nets and variables with attributes, a reg declared for a port, implicit nets
module sub (input a, input b, output y);
  assign y = a & b;
endmodule
module dut (clk, d, q, p, x);
  input clk;
  input [3:0] d;
  output [3:0] q;
  output p;
  output x;
  (* keep = "true" *) reg [3:0] q;
  (* src = "dut.sv:12" *) reg p;
  (* async_reg = "true", dont_touch = "yes" *) reg [1:0] sync;
  (* mark *) wire [3:0] w;
  (* init = 1 *) reg st = 1'b0;
  wire plain;
  assign w = d ^ {4{st}};
  assign plain = sync[1];
  sub u0 (.a(d[0]), .b(imp_conn), .y(imp_out));
  assign imp_ca = d[1] | imp_out;
  assign x = imp_ca ^ plain;
  always @(posedge clk) begin
    q <= w;
    p <= ^d;
    sync <= {sync[0], d[2]};
    st <= ~st;
  end
endmodule
