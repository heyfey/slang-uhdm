module dut(input logic [1:0] in, output logic [1:0] out);
  localparam int WD = 2;
  typedef enum logic [WD-1:0] { IDLE, RUN, DONE } st_t;
  for (genvar k = 0; k < 3; k++) begin : gf
    st_t cur;
    assign cur = st_t'(in) | st_t'(2'(k));
  end
  assign out = gf[0].cur;
endmodule
