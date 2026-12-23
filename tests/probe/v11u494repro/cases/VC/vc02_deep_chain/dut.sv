module dut(input int a, output int y);
  event e;
  int z;
  task automatic tk(input int x, output int o);
    begin : n1
      @(e) begin
        fork : f1
          begin
            begin : n2
              int deep;
              deep = x;
              o = deep;
            end
          end
        join
      end
    end
  endtask
  initial tk(a, z);
  assign y = z;
endmodule
