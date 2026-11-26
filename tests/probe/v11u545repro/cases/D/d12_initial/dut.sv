module top (output logic [7:0] o);
  localparam logic [7:0] D = 8'h88;
  logic [7:0] arr [2];
  initial arr = '{default: D};
  assign o = arr[0];
endmodule
