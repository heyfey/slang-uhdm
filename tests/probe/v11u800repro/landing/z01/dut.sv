module top(input logic clk, input logic [3:0] a, output logic [3:0] q);
  task automatic t_none;
    fork : fa
    join_none : fa
  endtask
  task automatic t_any(input int n);
    if (n > 0) begin
      fork
      join_any
    end
    else begin : alt
      fork : fb
      join : fb
    end
  endtask
  function automatic int f_none(input int x);
    fork
    join_none
    return x + 1;
  endfunction
  initial begin
    fork : outer
      begin
        fork : inner
        join_any : inner
      end
      begin
        fork
        join_none
        q = a;
      end
    join : outer
    t_none();
    t_any(2);
    q = f_none(1);
  end
  always @(posedge clk) begin : blk
    fork : fc
    join_none
    fork
      ;
    join_any
    fork : fd
      int v;
    join
  end
  for (genvar i = 0; i < 2; i++) begin : g
    initial begin
      fork : fe
      join_any : fe
      wait fork;
    end
  end
endmodule
