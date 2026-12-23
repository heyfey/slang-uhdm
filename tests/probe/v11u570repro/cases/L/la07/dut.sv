// two struct arguments of different types
package pk;
  typedef struct packed { logic [7:0] W; } a_s;
  typedef struct packed { shortint W; } b_s;
  typedef struct packed { int unsigned X; int unsigned Y; } dst_s;
  function automatic dst_s build(a_s a, b_s b);
    dst_s r;
    r.X = a.W;
    r.Y = b.W;
    return r;
  endfunction
  localparam a_s PA = '{W: 8'd5};
  localparam b_s PB = '{W: 16'sd7};
endpackage
module top #(parameter pk::dst_s CFG = pk::build(pk::PA, pk::PB)) (output logic [CFG.X+CFG.Y-1:0] o);
  assign o = '0;
endmodule
