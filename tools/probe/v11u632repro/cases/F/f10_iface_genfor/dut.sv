interface bus #(parameter int NB = 4);
  logic [NB-1:0] dd;
  for (genvar gk = 0; gk < 1; gk++) begin : gb
    function automatic logic red(input logic [NB-1:0] vv);
      return ^vv;
    endfunction
  end
endinterface
module top(output logic o);
  bus #(.NB(3)) bi();
  assign o = bi.gb[0].red(bi.dd);
endmodule
