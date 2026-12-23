// r11u495 grid SN, cell sn02: body NETS — `wire [7:0] w [N]`, a typedef'd
// element net, and a default-sized parameter (no override).
module sn02_nets #(parameter int N = 3) (input logic [7:0] a, output logic [7:0] o);
  typedef logic [7:0] byte_t;
  wire [7:0] w [N];
  wire byte_t t [N];
  wire [7:0] w2 [N][2];
  assign w[0] = a; assign t[0] = a; assign w2[0][0] = a;
  assign o = w[0] ^ t[0] ^ w2[0][0];
endmodule
