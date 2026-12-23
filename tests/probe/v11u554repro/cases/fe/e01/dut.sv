// a task local packed array of an enum ranged by a module parameter
module dut #(parameter int N = 3) (input logic [N-1:0][1:0] a, output logic [N-1:0][1:0] o);
  typedef enum logic [1:0] { S0, S1, S2 } st_t;
  task automatic cp(input st_t [N-1:0] x, output st_t [N-1:0] y);
    st_t [N-1:0] tmp;
    tmp = x;
    y = tmp;
  endtask
  always_comb begin
    st_t [N-1:0] r;
    cp(st_t'(a), r);
    o = r;
  end
endmodule
