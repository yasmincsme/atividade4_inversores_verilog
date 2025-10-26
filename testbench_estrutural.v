//iverilog testbench_estrutural.v inversor_estrutural.v -o build/d.out
//vvp build/d.out

`timescale 1ns / 1ps 

module tb_inv;
    reg a;
    wire y1, y2;

    inversor_estrutural gate_inst0(.b(y1), .a(a));
    inversor_estrutural gate_inst1(.b(y2), .a(y1));

    initial begin
        $dumpfile("wave/onda1.vcd");
        $dumpvars(0, tb_inv);
        $monitor ("Tempo=%0t | a=%b | y1=%b (saída 1) | y2=%b (saída 2)", $time, a, y1, y2);
        a = 1'b0;

        #5 a = 1'b1;

        #5 a = 1'b0;

        #5 a = 1'b1;

        #5 a = 1'b0;

        $finish;
    end

endmodule