typedef struct packed { bit u; int unsigned w; } o_t;
localparam o_t UMin = '{u: 1'b0, w: 3};
function automatic int unsigned uf(int unsigned a, o_t o);
  uf = a + o.w;
endfunction
localparam int unsigned UR = uf(2, UMin);
module dut (output logic [7:0] o);
  assign o = 8'd0;
endmodule
