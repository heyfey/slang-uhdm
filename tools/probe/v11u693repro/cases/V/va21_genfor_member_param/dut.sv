module dut #(parameter int WD = 2) (input logic [WD-1:0] in, output logic [WD-1:0] out [2]);
  typedef enum logic [WD-1:0] { IDLE, RUN, DONE } st_t;
  for (genvar k = 0; k < 2; k++) begin : gf
    st_t cur;
    assign cur = st_t'(in ^ WD'(k));
    assign out[k] = cur;
  end
endmodule
