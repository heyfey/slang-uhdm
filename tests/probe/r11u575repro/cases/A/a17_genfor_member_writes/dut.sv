// pass 575 grid A cell a17_genfor_member_writes (Tnoc tnoc_fabric's get_active_ports shape)
module sub #(parameter int SIZE_X = 2, parameter int SIZE_Y = 2)();
  for (genvar y = 0; y < SIZE_Y; ++y) begin : g_y
    for (genvar x = 0; x < SIZE_X; ++x) begin : g_x
      localparam bit [4:0] ACTIVE_PORTS = get_active_ports(y, x);
    end
  end
  function automatic bit [4:0] get_active_ports(int y, int x);
    bit [4:0] active_ports;
    active_ports[0] = (x < (SIZE_X - 1)) ? 1 : 0;
    active_ports[1] = (x > 0) ? 1 : 0;
    active_ports[2] = (y < (SIZE_Y - 1)) ? 1 : 0;
    active_ports[3] = (y > 0) ? 1 : 0;
    active_ports[4] = 1;
    return active_ports;
  endfunction
endmodule
module dut();
  sub u();
endmodule
