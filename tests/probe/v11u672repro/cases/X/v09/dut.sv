module top(output logic [3:0] o);
  int arr [4];
  initial o = arr.sum[3:0];
endmodule
