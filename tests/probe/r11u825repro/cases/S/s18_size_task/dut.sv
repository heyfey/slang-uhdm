module top(output logic [31:0] o);
  task automatic t(); o = $size(logic [5:0]); endtask
  initial t();
endmodule
