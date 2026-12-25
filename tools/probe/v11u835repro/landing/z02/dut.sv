// array query functions on variables and nets with literal bounds:
// ascending and descending, a negative bound, two dimensions with and
// without the dimension argument, packed and unpacked, into targets of
// several widths, in a localparam, a generate bound and a process
module top(input logic [7:0] in, output logic [3:0] o4, output logic [31:0] o32,
           output integer oi, output logic [7:0] o8);
  logic [7:0] dn;
  logic [0:5] up;
  wire [15:8] hi = 8'h00;
  logic signed [3:-2] neg;
  logic [3:0][7:0] two;
  logic [2:0] mem [0:9];
  localparam int L_LEFT = $left(dn);
  localparam int L_SIZE = $size(up);
  assign o4 = $left(dn);
  assign o32 = $right(up);
  assign o8 = $low(hi) + $high(hi);
  always_comb begin
    oi = $left(neg);
    oi = $right(neg);
    oi = $left(two);
    oi = $left(two, 2);
    oi = $high(mem);
    oi = $high(mem, 1);
    oi = $low(mem, 2);
    oi = $size(mem) + $bits(dn) + $increment(up) + $dimensions(two);
    oi = L_LEFT + L_SIZE;
  end
  for (genvar i = $low(dn); i <= $high(up) - 4; i++) begin : g
    logic b;
    assign b = in[i];
  end
endmodule
