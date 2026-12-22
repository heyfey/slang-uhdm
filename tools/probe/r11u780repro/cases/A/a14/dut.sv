module child #(parameter type id_t = logic, localparam type rt_t = id_t [3:0]) (input logic [15:0] a, output logic [15:0] o);
  function automatic logic [15:0] f(input logic [15:0] i);
    rt_t [1:0] x;
    x = i;
    return x;
  endfunction
  assign o = f(a);
endmodule
module dut(input logic [15:0] a, output logic [15:0] o);
  child #(.id_t(logic [1:0])) u (.a(a), .o(o));
endmodule
