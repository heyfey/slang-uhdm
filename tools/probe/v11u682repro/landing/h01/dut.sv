module top(input logic clk, input logic [7:0] i, input logic [1:0] s, output logic [7:0] o0,
           output logic [7:0] o1, output logic [7:0] o2, output logic [7:0] o3, output logic [7:0] o4);
  localparam int P = $bits(8'h1);
  parameter int Q = $bits(4'b0) + 1;
  logic [$bits(4'h3)-1:0] x;
  logic [7:0] m [2];
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  s_t st;
  function automatic logic [7:0] f(input logic [7:0] a);
    return a + $bits(8'h2);
  endfunction
  if ($bits(2'b0) == 2) begin : g
    assign o0 = $bits(8'h1) + 1;
  end
  always_ff @(posedge clk) o1 <= $bits(8'h7);
  always_comb begin
    case (s)
      2'd0: o2 = $bits(3'b0);
      2'd1: o2 = s[0] ? $bits(8'h1) : $bits(16'h1);
      default: o2 = {4'h0, {$bits(4'h0){1'b1}}};
    endcase
  end
  assign x = i[$bits(4'h0)-1:0];
  assign m[$bits(1'b0)] = f(i);
  assign m[0] = P + Q;
  assign st = '{a: $bits(4'h1), b: 4'h0};
  assign o3 = m[1] ^ {x, x} ^ st;
  initial o4 = $bits(8'h1);
endmodule
