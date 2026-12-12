module dut(input logic [1:0] in, output logic [1:0] out [3]);
  typedef enum logic [1:0] { IDLE, RUN, DONE } st_t;
  st_t cur [3];
  for (genvar k = 0; k < 3; k++) begin : gf
    assign cur[k] = st_t'(in + 'd1);
    assign out[k] = cur[k];
  end
endmodule
