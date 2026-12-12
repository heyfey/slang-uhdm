module dut(input logic [1:0] in, output logic [1:0] out [2][2]);
  typedef enum logic [1:0] { IDLE, RUN, DONE } st_t;
  for (genvar i = 0; i < 2; i++) begin : go
    for (genvar j = 0; j < 2; j++) begin : gi
      assign out[i][j] = st_t'(in);
    end
  end
endmodule
