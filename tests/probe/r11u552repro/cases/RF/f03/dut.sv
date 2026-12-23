module r #(parameter int N = 1)(output logic [15:0] o);
  function automatic bit [N-1:0][15:0] get_list(int n);
    bit [N-1:0][15:0] list;
    list = '0;
    for (int i = 0; i < N; i++) list[i] = 16'(n);
    return list;
  endfunction
  localparam bit [N-1:0][15:0] LIST = get_list(N);
  assign o = LIST[0];
endmodule
module top(output logic [15:0] o, output logic [15:0] p);
  r #(.N(3)) u(.o(o));
  r #(.N(5)) v(.o(p));
endmodule
