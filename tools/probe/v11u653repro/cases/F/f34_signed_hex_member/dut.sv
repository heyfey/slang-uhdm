module top(output logic [7:0] bus);
  typedef enum logic signed [7:0] {SN = 8'shF0, SP} s_t;
  assign bus[7:0] = SN;
endmodule
