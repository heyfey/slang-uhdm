// struct whose first member is the nested struct (index 0) and the read is the last member
package cfgp;
  typedef struct packed { logic [3:0] A; logic [7:0] B; logic [2:0] C; } in_s;
  typedef struct packed { in_s I; logic E; } top_s;
  localparam top_s DEFCFG = '{I: '{A: 4'd1, B: 8'd2, C: 3'd3}, E: 1'b0};
endpackage
module leaf #(parameter cfgp::top_s P = cfgp::DEFCFG) (output logic [7:0] o);
  localparam int unsigned BW = P.I.C + 1;
  assign o = 8'(BW);
endmodule
module top (output logic [7:0] o);
  leaf #(cfgp::DEFCFG) u (.o);
endmodule
