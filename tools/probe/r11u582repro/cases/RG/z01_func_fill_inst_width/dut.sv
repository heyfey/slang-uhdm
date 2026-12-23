module leaf #(parameter int N = 1) (output logic [N-1:0][15:0] o);
  function automatic bit [N-1:0][15:0] f(int n);
    bit [N-1:0][15:0] list;
    list = '0;
    list[0] = 16'(n);
    return list;
  endfunction
  assign o = f(3);
endmodule
module dut (output logic [24:0][15:0] o);
  leaf #(.N(25)) u (.o(o));
endmodule
