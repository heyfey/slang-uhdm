module dut #(parameter int PN = 2, parameter PU = 2, parameter logic [5:0] PL = 6'd1, parameter PS = 4'd1, parameter int signed PM = -2) (output logic o);
  localparam int LN = 3;
  localparam logic [5:0] LL = 6'd1;
  typedef enum logic [2:0] {EA, EB, EC} en_t;
  function automatic int cf(input int a); return a; endfunction
  logic [((4'd1 << 1) << 2):((4'd1 << 1) << 2)] r;
  assign o = r;
endmodule
