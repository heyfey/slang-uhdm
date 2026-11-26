// rank 29: an OUTPUT PORT `p::e_t [7:0] o [2]` of an instantiated child (unpacked_array_typedef_packed_elem).
package p;
  typedef enum logic [2:0] { H = 3'b100, L = 3'b011 } e_t;
endpackage
module leaf (input logic [7:0] i, output p::e_t [7:0] o [2]);
  import p::*;
  for (genvar s = 0; s < 2; s++) begin : g
    for (genvar k = 0; k < 8; k++) begin : h
      assign o[s][k] = i[k] ? H : L;
    end
  end
endmodule
module dut (input logic [7:0] i, output logic [47:0] f);
  import p::*;
  e_t [7:0] o [2];
  assign f = {o[1], o[0]};
  leaf u (.i, .o);
endmodule
