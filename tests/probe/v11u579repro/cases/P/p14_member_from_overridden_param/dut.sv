package pk;
  typedef struct packed { logic [15:0] F; logic [7:0] T; } cfg_t;
endpackage
module child import pk::*; #(parameter logic [15:0] W = 16'h1111) (output logic [3:0] o);
  localparam cfg_t P = '{F: W, T: 8'd5};
  assign o = P.F[11:8];
endmodule
module dut (output logic [3:0] o);
  child #(.W(16'h7A5B)) u (.o(o));
endmodule
