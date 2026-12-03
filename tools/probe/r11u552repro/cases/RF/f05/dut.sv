module r #(parameter int N = 1)(output logic [15:0] o);
  function automatic bit [N-1:0][15:0] get_list(int n);
    bit [N-1:0][15:0] list;
    list = '0;
    return list;
  endfunction
  localparam bit [N-1:0][15:0] LIST = get_list(N);
  assign o = LIST[0];
endmodule
module top(output logic [15:0] o);
  r #(.N(29)) u(.o(o));
endmodule
