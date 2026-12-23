package pk;
  typedef enum logic [1:0] { IDLE, BUSY, DONE } st_e;
  typedef st_e [0:1][0:2] map_t;
  typedef struct packed { logic [2:0] id; map_t M; } cfg_t;
  localparam cfg_t CFG = '{id: 3'd5, M: '{'{IDLE, BUSY, DONE}, '{default: BUSY}}};
  localparam cfg_t CFG2 = '{id: 3'd2, M: '{default: '{default: DONE}}};
endpackage
module sub #(parameter pk::cfg_t P = pk::CFG) (output logic [1:0] o);
  assign o = P.M[1][2];
endmodule
module dut (output logic [1:0] o [3]);
  for (genvar g = 0; g < 3; g++) begin : gf
    if (g == 1) begin : one
      sub #(.P(pk::CFG2)) u (.o(o[g]));
    end else begin : oth
      sub u (.o(o[g]));
    end
  end
endmodule
