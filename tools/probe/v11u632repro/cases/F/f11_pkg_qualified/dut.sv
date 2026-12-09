package pk;
  parameter int PW = 3;
endpackage
module top #(parameter int NB = 4) (input logic [NB-1:0] din, output logic dout);
  if (NB > 1) begin : gb
    function automatic logic red(input logic [pk::PW-1:0] vv);
      return ^vv;
    endfunction
    assign dout = red(din[2:0]);
  end
endmodule
