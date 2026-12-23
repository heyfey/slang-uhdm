package p;
typedef logic [3:0] t;
endpackage
package q;
typedef struct packed { p::t [1:0] m; } s_t;
endpackage
interface ifc;
  logic [3:0] d;
  function automatic logic [3:0] g(input logic [3:0] x);
    return d ^ x;
  endfunction
endinterface
module oh #(parameter int WIDTH = 2) (input logic [WIDTH-1:0] a, output logic [WIDTH-1:0] y, output logic [7:0] z);
  q::s_t s;
  assign z = s;
  if (WIDTH == 2) begin : g
    function automatic logic [WIDTH-1:0] f(logic [WIDTH-1:0] bits);
      return bits;
    endfunction
    assign y = f(a);
  end
endmodule
module top(input logic [1:0] a, input logic [3:0] i, output logic [1:0] y, output logic [7:0] z, output logic [3:0] o);
  ifc ia[2]();
  assign o = ia[1].g(i);
  oh #(.WIDTH(2)) u(.a(a), .y(y), .z(z));
endmodule
