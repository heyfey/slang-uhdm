package pkg;
  parameter logic [3:0] P = 4'b1010;
  parameter logic [3:0] Q = 4'b0110;
  parameter int I = 7;
  parameter U = 5;
  localparam logic [11:0] W12 = 12'habc;
  parameter logic signed [7:0] S8 = -8'sd3;
  parameter bit [3:0] B4 = 4'd9;
  typedef struct packed { logic [1:0] x; logic [1:0] y; } s_t;
  parameter s_t SP = '{x: 2'd1, y: 2'd2};
  typedef enum logic [1:0] { EA, EB, EC } e_t;
  parameter e_t EP = EB;
endpackage
module dut(input wire [3:0] a, output wire [3:0] o);
  function automatic logic get_first(input logic [3:0] v); return v[1]; endfunction
  function automatic logic [3:0] fl(input logic [3:0] z); return ~z; endfunction
  wire w;
  assign w = get_first(fl(pkg::P));
  assign o = {3'b0, w};
endmodule
