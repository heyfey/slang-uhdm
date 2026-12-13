typedef logic [3:0] nib_t;
typedef nib_t [1:0] sh_t;
module zz_unused (input logic [7:0] r, output logic [7:0] o);
  sh_t zm [2];
  assign zm[0] = r;
  assign zm[1] = r;
  assign o = zm[0] & zm[1];
endmodule
module top #(parameter bit EN = 0) (input logic [7:0] r, output logic [7:0] o);
  sh_t tm [2];
  assign tm[0] = r;
  assign tm[1] = ~r;
  if (EN) begin : g
    zz_unused z (.r(r), .o(o));
  end else begin : h
    assign o = tm[0] ^ tm[1];
  end
endmodule
