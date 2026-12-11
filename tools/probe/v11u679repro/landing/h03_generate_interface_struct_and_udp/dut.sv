primitive udp_and(output o, input a, input b);
  table
    1 1 : 1;
    0 ? : 0;
    ? 0 : 0;
  endtable
endprimitive
interface ifc(input wire a, input wire b);
  wire w;
  assign w = a & b;
endinterface
module top(input wire a, input wire b, input wire [2:0] v, output wire [2:0] o,
           output wire p, output wire q, output wire u);
  typedef struct packed { logic x; logic y; } s_t;
  wire s_t s;
  assign s = {a, b};
  ifc f(.a(a), .b(b));
  for (genvar n = 0; n < 3; n++) begin : gl
    and g(o[n], v[n] & a, ~b);
  end
  if (1) begin : gi
    or g(p, s.x & s.y, f.w | a);
  end
  xor g2(q, s.x ^ s.y, f.w & b);
  udp_and u1(u, a & b, ~a);
endmodule
