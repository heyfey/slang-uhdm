module sub(output [63:0] o);
  parameter PH = 8'hA5;
  localparam [63:0] R = PH;
  initial $display("%d", R);
  assign o = 0;
endmodule
module top(output [63:0] o0, output [63:0] o1, output [63:0] o2);
  wire [63:0] w[3];
  for (genvar i = 0; i < 3; i++) begin : g
    sub u(w[i]);
  end
  assign o0 = w[0];
  assign o1 = w[1];
  assign o2 = w[2];
endmodule
