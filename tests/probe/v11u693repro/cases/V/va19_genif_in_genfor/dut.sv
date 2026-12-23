module dut(input logic [1:0] in, output logic [1:0] out [3]);
  typedef enum logic [1:0] { IDLE, RUN, DONE } st_t;
  for (genvar k = 0; k < 3; k++) begin : gf
    if (k != 1) begin : gi
      st_t cur;
      assign cur = st_t'(in);
      assign out[k] = cur;
    end else begin : ge
      assign out[k] = st_t'(in);
    end
  end
endmodule
