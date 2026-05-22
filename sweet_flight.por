programa
{
	funcao inicio()
	{
		inteiro aviao [4]
		inteiro assento [4]
		inteiro reserva_aviao[20]
		cadeia reserva_passageiro[20]
		inteiro opcao
		inteiro total_reservas = 0
	
	faca
	{
		escreva("=========================\n")
		escreva("=== MENU SWEET FLIGHT ===\n")
		escreva("=========================\n")
		escreva("1 - Registrar nº de cada avião\n") 
		escreva("2 - Registrar assentos disponíveis\n") 
		escreva("3 - Reservar passagem aérea\n") 
		escreva("4 - Realizar consulta por avião\n") 
		escreva("5 - Realizar consulta por passageiro\n") 
		escreva("6 - Encerrar\n")
		escreva("Escolha uma opção: ")
		leia(opcao)
	
		escolha (opcao)
		{
			caso 1:
				escreva ("\n=== Registrar Nº do Avião ===\n")
				para (inteiro i = 0; i < 4; i++)
				{
					escreva("Digite o número de identificação para o avião ", i + 1, ": ")
        				leia(aviao[i])
				}
				escreva("\nOs 4 aviões foram registrados com sucesso!\n")
    				pare
	
			caso 2:
				escreva ("\n=== Registrar Assentos ===\n")
				para (inteiro i = 0; i < 4; i++)
				{
					escreva("Digite o número de assentos disponíveis para o avião", i + 1, ": ")
        				leia(assento[i])
				}
				escreva("\nOs assentos foram registrados com sucesso!\n")
				pare

			caso 3:
				escreva ("\n=== Reservar Passagem ===\n")
					se (total_reservas >= 20)
					{
						escreva("\nO sistema atingiu o limite máximo de 20 reservas!\n")
					}
					senao
					{
						inteiro aviao_desejado
						escreva("Digite o voo desejado: ")
						leia(aviao_desejado)

						inteiro posicao_aviao = -1
						para (inteiro i = 0; i < 4; i++)
						{
							se (aviao[i] == aviao_desejado)
							{
								posicao_aviao = i
							}
						}
						se (posicao_aviao == -1)
						{
							escreva("\nEsse avião não existe\n")
						}
						senao
						{
							se (assento[posicao_aviao] == 0)
							{
								escreva("\nNão há assentos disponíveis para este avião!\n")
							}
							senao
							{
								escreva("\n*** Avião Disponível!!! Vamos ler o nome do passageiro... ***\n")
								escreva("Digite o nome do passageiro: ")
								leia(reserva_passageiro[total_reservas])

								reserva_aviao[total_reservas] = aviao_desejado
								assento[posicao_aviao] = assento[posicao_aviao] - 1
								total_reservas = total_reservas + 1
								
								escreva("\nReserva realizada com sucesso!\n")
							}
						}
					}					
				pare

			caso 4:
				escreva ("\n=== Consultar Avião ===\n")
				inteiro aviao_consulta
				escreva("Digite o número do avião que deseja consultar: ")
				leia(aviao_consulta)
				
				inteiro posicao_aviao = -1
				para (inteiro i = 0; i < 4; i++)
				{
					se (aviao[i] == aviao_consulta)
						{
							posicao_aviao = i
						}
				}
					se (posicao_aviao == -1)
					{
						escreva("\nEste avião não existe!\n")
					}
					senao
					{
						escreva("\n*** Passageiros com reserva no avião ", aviao_consulta, " ***\n")
						logico encontrou_reserva = falso
						para (inteiro r = 0; r < total_reservas; r++)
						{
							se (reserva_aviao[r] == aviao_consulta)
							{
								escreva("\n - ", reserva_passageiro[r], "\n")
								encontrou_reserva = verdadeiro
							}
						}
						se (encontrou_reserva == falso)
						{
							escreva("Não há reservas realizadas para este avião!\n")
						}
					}
					pare

			caso 5:
				escreva ("\n=== Consultar por Passageiro ===\n")
				cadeia passageiro_consulta
				escreva("Digite o nome do passageiro que deseja consultar: ")
				leia(passageiro_consulta)

				escreva("\n*** Reservas encontradas para o cliente: ", passageiro_consulta, " ***\n")
				logico encontrou_reserva_pass = falso

				para (inteiro r = 0; r < total_reservas; r++)
				{
					se (reserva_passageiro[r] == passageiro_consulta)
					{
						escreva("- Agendado no avião número: ", reserva_aviao[r], "\n")
						encontrou_reserva_pass = verdadeiro // Achou pelo menos uma reserva
					}
				}
				se (encontrou_reserva_pass == falso)
				{
					escreva("Não há reservas realizadas para este passageiro!\n")
				}
				pare

			caso 6:
				escreva ("\nEncerrar Sistema com Sucesso!\n")
				pare

			caso contrario:
				escreva("\nOppção Inválida! Tente Novamente!\n\n")

			}
			se (opcao !=6 )
			{
				escreva("\nPressione ENTER para voltar ao menu...")
				cadeia pausa
				leia(pausa)
				limpa()		
			}
			
		} enquanto (opcao !=6 )
	}
}
