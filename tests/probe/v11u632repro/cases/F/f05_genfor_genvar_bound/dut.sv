module top (input logic [3:0] din, output logic [1:0] dout);
  for (genvar gk = 1; gk < 3; gk++) begin : gb
    function automatic logic red(input logic [gk:0] vv);
      return ^vv;
    endfunction
    assign dout[gk-1] = red(din[gk:0]);
  end
endmodule
