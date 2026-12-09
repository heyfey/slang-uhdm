module ch #(parameter int NB = 4) (input logic [NB-1:0] din, output logic dout);
  if (NB > 1) begin : gb
    function automatic logic red(input logic [NB-1:0] vv);
      return ^vv;
    endfunction
    assign dout = red(din);
  end
endmodule
module top(input logic [7:0] di, output logic do1, output logic do2);
  ch #(.NB(8)) u8(.din(di), .dout(do1));
  ch #(.NB(3)) u3(.din(di[2:0]), .dout(do2));
endmodule
