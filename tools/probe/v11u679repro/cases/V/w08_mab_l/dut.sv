interface ifc(input wire a, input wire b);
  wire w;
  assign w = a & b;
endinterface
module dut(input wire a, b, c, en, input wire [3:0] d, output wire y);
  typedef struct packed { logic x; logic z; } s_t;
  wire s_t s;
  wire [1:0] m [1:0];
  assign s = {a, b};
  assign m[0] = d[1:0];
  assign m[1] = d[3:2];
  ifc f(.a(a), .b(b));
  bufif1 g(y, c, m[a][b] & en);
endmodule
