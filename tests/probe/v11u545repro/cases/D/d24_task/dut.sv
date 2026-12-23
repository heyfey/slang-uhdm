module top (output logic [7:0] o);
  localparam logic [7:0] D = 8'h71;
  logic [7:0] arr [2];
  task automatic t();
    arr = '{default: D};
  endtask
  initial t();
  assign o = arr[0];
endmodule
