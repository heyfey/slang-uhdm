interface ifc;
  task t(input integer a);
    $display("t %0d", a);
  endtask
endinterface

module top;
  ifc i[1:0]();
  initial i[0].t(1);
endmodule
